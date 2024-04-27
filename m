From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Sat, 27 Apr 2024 16:24:34 +0000
Message-ID: <294588.c2081018054@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-2081018054
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to add that I had the exact same issue 2 times now. My nextcloud instance is on a mounted nfs volume and sometimes the `config.php` file just gets corrupted. Only restore from backup seems to help.
