From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 04 Mar 2024 16:50:44 +0000
Message-ID: <290808.c1977033010@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1977033010
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm focusing on getting corretto11 running as it does not seem to depend on metal. I've managed to get past the configure stage, but during the build stage it gets configured again because of a [step on the gradle definitions](https://github.com/corretto/corretto-11/blob/4bf3198659d5dae48d9143e7fc8380a9260a142d/installers/mac/tar/build.gradle#L63).
