From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ESPHome module: Failure to compile firmware because of DynamicUsers
Date: Wed, 11 Sep 2024 01:53:38 +0000
Message-ID: <339557.c2342458028@nixpkgs.nixlore.dev>
In-Reply-To: <339557@nixpkgs.nixlore.dev>
References: <339557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339557#issuecomment-2342458028
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you delete the 2 dirs before starting the service? Without that option, it should be able to see both dirs but it won't recreate that private symlink so you should delete it first but make a backup of your config.

- `/var/lib/esphome`
- `/var/lib/private/esphome`
