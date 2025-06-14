From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.transmission: Service fails to launch
Date: Sat, 14 Jun 2025 07:07:44 +0000
Message-ID: <410761.c2972389225@nixpkgs.nixlore.dev>
In-Reply-To: <410761@nixpkgs.nixlore.dev>
References: <410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410761#issuecomment-2972389225
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my case, /var/lib/acme is a symlink pointing to /persist/var/lib/acme:

Try with bind mount instead?
