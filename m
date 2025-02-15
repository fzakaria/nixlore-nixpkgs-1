From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix70: 7.0.8 -> 7.0.9
Date: Sat, 15 Feb 2025 07:26:18 +0000
Message-ID: <380865.c2660790087@nixpkgs.nixlore.dev>
In-Reply-To: <380865@nixpkgs.nixlore.dev>
References: <380865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380865#issuecomment-2660790087
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see some warnings you might wanma address at some point

substituteStream() in derivation zabbix-server-7.0.9: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './m4/check_enum.m4')
substituteStream() in derivation zabbix-server-7.0.9: WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/check_enum.m4'
substituteStream() in derivation zabbix-server-7.0.9: WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_oracle_oci.m4'
substituteStream() in derivation zabbix-server-7.0.9: WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/iconv.m4'
substituteStream() in derivation zabbix-server-7.0.9: WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/openipmi.m4'
substituteStream() in derivation zabbix-server-7.0.9: WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libevent.m4'
