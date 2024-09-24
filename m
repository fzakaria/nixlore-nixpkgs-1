From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fahcontrol, fahviewer: drop
Date: Tue, 24 Sep 2024 17:27:47 +0000
Message-ID: <344254.c2371893565@nixpkgs.nixlore.dev>
In-Reply-To: <344254@nixpkgs.nixlore.dev>
References: <344254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344254#issuecomment-2371893565
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pygtk` drop would break GIMP plugin support, so either that should be explicitly removed or it should wait for the imminent GIMP 3 release (my personal preference). Otherwise looks good.
