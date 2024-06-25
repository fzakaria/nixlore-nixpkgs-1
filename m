From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Filebeat service due to hard-coded default.
Date: Tue, 25 Jun 2024 14:59:48 +0000
Message-ID: <280535.c2189194637@nixpkgs.nixlore.dev>
In-Reply-To: <280535@nixpkgs.nixlore.dev>
References: <280535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280535#issuecomment-2189194637
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no idea how I could oversee this in the first place. But it's possible to disable the output using `services.filebeat.settings.output.elasticsearch.enabled = false;` (@fifthecho (ping to force notification, in case you still need this)).

I am going to continue working on https://github.com/NixOS/nixpkgs/pull/322425 to improve the documentation of the module for the option search.
