From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnuradio3_8: remove
Date: Mon, 18 Nov 2024 14:57:32 +0000
Message-ID: <356976.c2483295502@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976#issuecomment-2483295502
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qradiolink` failure seems like it might relate to `spdlog` being in `-I` rather than `-isystem`, making the nested include fail. (Just a guess.)
