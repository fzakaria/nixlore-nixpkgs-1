From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Fri, 01 Mar 2024 08:40:06 +0000
Message-ID: <292450.c1972753451@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1972753451
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `akonadiserverrc` already includes `QMYSQL` as the driver, so as people start trying akonadi stuff they all will have this file configured to use mysql, potentially making the switch harder (requiring manual intervention to use sqlite).

I don't know what the right step here is, but at to least raise the concern of a automatic-migration process to upstream.

Edit: even with an automatic migration from the KDE part, in nixos if we just switch from mysql to sqlite, after the rebuild switch, mysql is gone, so can't be done anything really.
