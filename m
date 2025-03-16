From: "terxw" <terxw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Sun, 16 Mar 2025 10:19:19 +0000
Message-ID: <385497.c2727316925@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2727316925
X-GitHub-Login: terxw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reverting my flake.lock to nixpkgs "8f3e1f807051e32d8c95cd12b9b421623850a34d", nixpkgs unstable "2ff53fe64443980e139eaa286017f53f88336dd0", kernel 6.12.13, I can boot to qtile with kmscon.enabled = true;
 
Edit: typos
