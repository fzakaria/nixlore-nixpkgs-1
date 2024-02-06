From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Tue, 06 Feb 2024 17:39:57 +0000
Message-ID: <263404.c1930449228@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1930449228
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way to run `firefoxpwa runtime patch` automatically when the `firefox` package is updated? Because I think that now, when `firefox` is updated, the PWAsForFirefox runtime stored at `$out/share/firefoxpwa/runtime` will remain the old one, unless the user manually runs `firefoxpwa runtime patch` each time after `firefox` is updated.
