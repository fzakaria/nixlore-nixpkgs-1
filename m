From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 12 Mar 2024 12:12:04 +0000
Message-ID: <290808.c1991510660@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1991510660
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense that they were mixed, part of the build used my machine's actual XCode.app.
I've deleted it to reduce the number of moving parts.
Pushed the current state.
