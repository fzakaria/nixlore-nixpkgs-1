From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: hang on start screen
Date: Wed, 09 Jul 2025 14:18:17 +0000
Message-ID: <423577.c3052852792@nixpkgs.nixlore.dev>
In-Reply-To: <423577@nixpkgs.nixlore.dev>
References: <423577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423577#issuecomment-3052852792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could very well be that the configuration / cache files in `~/.{cache,config,local/share}/MuseScore` are not compatible with the new release. Try to delete them if you won't mind loosing your configs.
