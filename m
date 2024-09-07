From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-lovelace-components.horizon-card: init at 1.1.0
Date: Sat, 07 Sep 2024 01:22:23 +0000
Message-ID: <339265.c2334986130@nixpkgs.nixlore.dev>
In-Reply-To: <339265@nixpkgs.nixlore.dev>
References: <339265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339265#issuecomment-2334986130
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build it by patching `fetch-yarn-deps` to ignore `@link:` just like it ignored `@file:`

See https://github.com/mrene/nixpkgs/commit/f7a3a25bab9c9e95820678af49befa5513cc52a7 and https://github.com/mrene/nixpkgs/commit/73687dfbcbe8bbf58a87f8a0cb0370f352f28c2a
