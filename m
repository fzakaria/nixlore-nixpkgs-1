From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_mealie_1.9.0_=E2=86=92_1.10.2?=
Date: Mon, 15 Jul 2024 07:24:03 +0000
Message-ID: <325120.c2227850878@nixpkgs.nixlore.dev>
In-Reply-To: <325120@nixpkgs.nixlore.dev>
References: <325120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325120#issuecomment-2227850878
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @ThoFrank, I tried to upgrade it, but it seams like the dependency `python-ldap` doesn't work with python `3.12`, and I got a build error on the `extruct` dependency for python `3.11`.

For now, I don't know if that's worth refactoring the package build to such a heavy process as your solution (though I am grateful you took the time to help us tackle this issue), but if it's really impossible to make it work otherwise, we may have to implement that.
