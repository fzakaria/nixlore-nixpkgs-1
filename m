From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Wed, 24 Sep 2025 01:47:47 +0000
Message-ID: <395534.c3326154873@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#issuecomment-3326154873
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruffle still does not have perfect compatibility with Homestuck flashes. The dependency on Electron 9 is why I didn't PR a package for this years ago, and now that TUHC is discontinued I don't think it makes sense to do so now. It's not like it's difficult to run it on NixOS via the Flatpak anyway.
