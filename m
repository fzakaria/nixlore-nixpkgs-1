From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libimobiledevice`: missing symbols `userpref_get_paired_udids`, `userpref_read_pair_record` and `pair_record_get_host_id`
Date: Tue, 18 Jun 2024 21:25:04 +0000
Message-ID: <320883.c2177008497@nixpkgs.nixlore.dev>
In-Reply-To: <320883@nixpkgs.nixlore.dev>
References: <320883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320883#issuecomment-2177008497
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at the source of `libimobiledevice` at the commit, which nixos uses.
The functions mentioned are already present at that time.

userpref_get_paired_udids: https://github.com/libimobiledevice/libimobiledevice/blob/860ffb707af3af94467d2ece4ad258dda957c6cd/common/userpref.c#L229
userpref_read_pair_record: https://github.com/libimobiledevice/libimobiledevice/blob/860ffb707af3af94467d2ece4ad258dda957c6cd/common/userpref.c#L322
pair_record_get_host_id: https://github.com/libimobiledevice/libimobiledevice/blob/860ffb707af3af94467d2ece4ad258dda957c6cd/common/userpref.c#L1099
