From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 30 Jul 2024 21:38:35 +0000
Message-ID: <293498.c2259256347@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-2259256347
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey afh!
One common idiom I see is using makeWrapper to make a bundled binary available at the command line.
I'm wondering if we could facilitate that here.
