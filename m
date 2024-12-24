From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Tue, 24 Dec 2024 23:25:43 +0000
Message-ID: <335846.c2561488074@nixpkgs.nixlore.dev>
In-Reply-To: <335846@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#issuecomment-2561488074
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service generator works! Uses ``wantedBy = [ "local-fs.target" ];`` to get automounted at boot/system rebuild etc.
Here it is using the sample config from the pr description.
![Using the sample config from the pr description](https://github.com/user-attachments/assets/286803d0-e7eb-4573-80c1-967f53fd7e3d)

I havent done speed/balancing tests to validate that autotier itself is working as intended, but creating files is working, and the nixos module is now working as expected.
