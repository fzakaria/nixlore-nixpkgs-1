From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libimobiledevice`: missing symbols `userpref_get_paired_udids`, `userpref_read_pair_record` and `pair_record_get_host_id`
Date: Wed, 19 Jun 2024 03:58:31 +0000
Message-ID: <320883.c2177572629@nixpkgs.nixlore.dev>
In-Reply-To: <320883@nixpkgs.nixlore.dev>
References: <320883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320883#issuecomment-2177572629
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this might be an issue which should be reported upstream, it seems the linker isn't linking things from `common` as a symbol that is accessible.
