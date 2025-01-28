From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpl3550cdw: init at 1.0.2-0
Date: Tue, 28 Jan 2025 17:05:12 +0000
Message-ID: <368205.c2619582705@nixpkgs.nixlore.dev>
In-Reply-To: <368205@nixpkgs.nixlore.dev>
References: <368205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368205#issuecomment-2619582705
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I noticed that `$out/bin` does not contain any files, is that intentional?

I removed `mkdir $out/bin` in  [147dc69](https://github.com/NixOS/nixpkgs/commit/147dc69ef783067ff54d0f4c97fe317c465f4108)
