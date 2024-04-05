From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_check-wmiplus_/_check=5Fwmi=5Fplus_1.65_?= =?utf-8?q?=E2=86=92_1.68?=
Date: Fri, 05 Apr 2024 08:52:34 +0000
Message-ID: <301654.c2039262309@nixpkgs.nixlore.dev>
In-Reply-To: <301654@nixpkgs.nixlore.dev>
References: <301654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301654#issuecomment-2039262309
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This repository has the latest: https://github.com/peterhoeg/checkwmiplus but if anyone is willing to take it on, that would be great as I personally no longer have a need for it.

Version 1.67 seems to add support for doing WMI calls via a proxy: https://github.com/cesbit/aiowmi/tree/main/contrib/wmic_server

So there is a little work ahead to adapt check-wmiplus in nixpkgs to use that.
