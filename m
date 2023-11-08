From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salut: init at unstable-2022-12-17
Date: Wed, 08 Nov 2023 09:17:24 +0000
Message-ID: <265564.c1801387204@nixpkgs.nixlore.dev>
In-Reply-To: <265564@nixpkgs.nixlore.dev>
References: <265564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265564#issuecomment-1801387204
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package for me builds successfully [as well](https://codeberg.org/kiara/cfg/commit/800e7812c67f4f1f12ac97eb43cf437db516d382).
i'll have to admit i'm new to this package, but using the default config and a test message (`$ notify-send vanilla "Sunset Rollercoaster"`) i'm unfortunately still running into the following error: `GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files`
