From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Thu, 01 May 2025 13:34:06 +0000
Message-ID: <403243.c2844856850@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#issuecomment-2844856850
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The master branch of the upstream repo was updated 5 hours ago. I would probably recommend that you wait until the swift rework is out and package the source build since you would probably need to patch out the "Update telegram" button that appears whenever the version is out of date since there's no way to hide it and using it requires write permissions to the installation directory
