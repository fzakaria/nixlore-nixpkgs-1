From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statusnotifier-systray-gtk4
Date: Wed, 14 Aug 2024 01:47:10 +0000
Message-ID: <334000.c2287675054@nixpkgs.nixlore.dev>
In-Reply-To: <334000@nixpkgs.nixlore.dev>
References: <334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334000#issuecomment-2287675054
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was a wrongly set c standard in the meson file in the project, the author corrected it and now it builds!
