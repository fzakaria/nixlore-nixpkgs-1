From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Fri, 02 Jan 2026 20:36:04 +0000
Message-ID: <385497.c3706186212@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-3706186212
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the record, kmscon has to NOT hold the GPU hostage.

rn i am with my pr that fixes the package & module. if hwaccel is false then you shouldn't worry about it. Seats won't get messed up anymore hopefully
