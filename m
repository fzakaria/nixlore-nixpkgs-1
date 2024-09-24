From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 24 Sep 2024 09:02:22 +0000
Message-ID: <314934.c2370691021@nixpkgs.nixlore.dev>
In-Reply-To: <314934@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#issuecomment-2370691021
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory all things needed are within an Appimage. But that doesnt really mean that everyone sticks to this. I have had multiple appimages before that would tell me to also install x y and z.

Besides that, its either not in there, or whats just as likely, its in there but has that weird exact issue described in the appimage-builder issue i showed. 

Im experimenting with building Pyfa from source, but that needs a setup.py as far as i can tell, which i would need to get merged upstream
