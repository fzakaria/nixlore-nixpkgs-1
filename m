From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] apple-sdk: propagate the `libutil` library
Date: Thu, 07 Nov 2024 00:55:12 +0000
Message-ID: <353873.c2461101931@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873#issuecomment-2461101931
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libutil.h` is used by several source releases (e.g., file_cmds, shell_cmds, system_cmds, etc).
