From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious settings are not applied
Date: Mon, 01 Jan 2024 16:31:47 +0000
Message-ID: <277359.c1873391771@nixpkgs.nixlore.dev>
In-Reply-To: <277359@nixpkgs.nixlore.dev>
References: <277359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277359#issuecomment-1873391771
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj19 As documented in Invidious' [example configuration](https://github.com/iv-org/invidious/blob/97c4165f55c4574efb554c9dae8d919d08da1cdd/config/config.example.yml#L485), the `default_user_preferences` only apply to users connecting without a preferences cookie, so you need to clear your cookies for the localization to apply to you. As your custom configuration appears correctly in the `INVIDIOUS_CONFIG` environment variable, I don't think this is a bug of the NixOS module.
Can you please clear your cookies (or at least the one called `PREFS`) for your Invidious instance and try again?
