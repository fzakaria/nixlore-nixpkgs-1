From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Wed, 31 Jan 2024 07:44:17 +0000
Message-ID: <284736.c1918556892@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1918556892
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see similar logs here: several attempts to find `libdbus-1.so` and its variants at different places with no luck. However, it is not guaranteed that these loads triggered the error you encountered. Furthermore, I can start Mathematica without issues even in the face of these failed attempts. I am using KDE, but I am unsure if this matters. I need to think about the bigger picture.
