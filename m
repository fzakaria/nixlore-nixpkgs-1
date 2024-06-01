From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error NU1301 on dotnet restore on nixpkgs `ad57eef4ef0659193044870c731987a6df5cf56b`
Date: Sat, 01 Jun 2024 11:50:13 +0000
Message-ID: <316374.c2143420342@nixpkgs.nixlore.dev>
In-Reply-To: <316374@nixpkgs.nixlore.dev>
References: <316374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316374#issuecomment-2143420342
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect
anything before `4a817d2083d6cd7068dc55511fbf90f84653b301` is ok
anything after and including the above commit causes the issue
