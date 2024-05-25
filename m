From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-messages: 23.10.0 -> 24.5.0
Date: Sat, 25 May 2024 12:55:53 +0000
Message-ID: <314343.c2131245630@nixpkgs.nixlore.dev>
In-Reply-To: <314343@nixpkgs.nixlore.dev>
References: <314343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314343#issuecomment-2131245630
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lomiri.telephony-service` and `lomiri.lomiri-indicator-network` fail due to the GLib issue. They're dependencies for the Lomiri shell & system settings app.
