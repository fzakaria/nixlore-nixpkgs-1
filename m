From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 11 Jan 2025 15:45:28 +0000
Message-ID: <372911.c2585307719@nixpkgs.nixlore.dev>
In-Reply-To: <372911@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#issuecomment-2585307719
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good job on catching that, thank you. 

The output of `-- version` is quite lengthy, and I don't know how complex of an output the check version hook can handle. Might be best to just remove that hook?

Or perhaps mark it as only available for linux?
