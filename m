From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't add paths to XDG_DATA_DIRS before /run/current-system/sw/share
Date: Sun, 28 Jan 2024 03:23:32 +0000
Message-ID: <282076.c1913431942@nixpkgs.nixlore.dev>
In-Reply-To: <282076@nixpkgs.nixlore.dev>
References: <282076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282076#issuecomment-1913431942
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, the maintainers of platformdirs @gaborbernat, @ofek, How can we get global path `/run/current-system/sw/share` by `platformdirs.site_data_dir` without changing `XDG_DATA_DIRS`?
