From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: unbreak on darwin
Date: Tue, 17 Jun 2025 12:01:34 +0000
Message-ID: <417500.c2980104912@nixpkgs.nixlore.dev>
In-Reply-To: <417500@nixpkgs.nixlore.dev>
References: <417500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417500#issuecomment-2980104912
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've turned on `hardeningDisable` unconditionally for now. Hopefully, this will be good as a temporary workaround.
Edit: gettext has an update in #405793
