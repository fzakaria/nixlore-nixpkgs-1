From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openjpeg disable ia32 failing tests
Date: Sat, 23 Nov 2024 15:13:03 +0000
Message-ID: <358443.c2495510068@nixpkgs.nixlore.dev>
In-Reply-To: <358443@nixpkgs.nixlore.dev>
References: <358443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358443#issuecomment-2495510068
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same tests were reported failing on x64 linux in: https://github.com/NixOS/nixpkgs/pull/358432#issuecomment-2495507800. however were not failing for me on x64 linux built with gcc13 & gcc14. might end up disabling this test suite if we see more issues.
