From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client not staying logged in
Date: Sun, 03 Mar 2024 15:29:19 +0000
Message-ID: <293019.c1975197749@nixpkgs.nixlore.dev>
In-Reply-To: <293019@nixpkgs.nixlore.dev>
References: <293019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293019#issuecomment-1975197749
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a super flaky bug with libsecret and the keyring. Essentially you need to enable some sort of keyring (I use gnome-keyring) and see if it works, or try playing around with it (e.g. creating/deleting stores). Also attempt to have it unlock automatically on login.
