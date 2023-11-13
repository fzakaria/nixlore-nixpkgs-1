From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: 3.4.34.2 -> 3.4.35.2
Date: Mon, 13 Nov 2023 19:11:46 +0000
Message-ID: <267272.c1808850129@nixpkgs.nixlore.dev>
In-Reply-To: <267272@nixpkgs.nixlore.dev>
References: <267272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267272#issuecomment-1808850129
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying out rewriting this package to build from source. Poured in several hours and I might be almost there. It's just difficult to package software that uses gradle (requires working around so many build-time downloads that nixpkgs doesn't allow aside from fetch* methods)
