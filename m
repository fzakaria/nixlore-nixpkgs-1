From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.
Date: Fri, 03 Jan 2025 23:33:16 +0000
Message-ID: <370728.c2569933348@nixpkgs.nixlore.dev>
In-Reply-To: <370728@nixpkgs.nixlore.dev>
References: <370728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370728#issuecomment-2569933348
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand. That repo doesn't have any configuration at all for `services.forgejo`.

How is this impacting you? Directly eval'ing the option doesn't tell me why you're even seeing this error since you're not using it.

When I worked around the impurity in your config, I didn't see the reported error at all.
