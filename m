From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT6: init at 2024.01
Date: Sat, 30 Mar 2024 02:35:48 +0000
Message-ID: <299899.c2027885658@nixpkgs.nixlore.dev>
In-Reply-To: <299899@nixpkgs.nixlore.dev>
References: <299899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299899#issuecomment-2027885658
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor update, removed the SPI image config "override" with a force push because it doesn't seem to work. The board panics when booting from SPI. It might work with 2024.04, further citation needed.

Update: Confirmed that SPI boot works with v2024.04-rc5. Too tired to dig into why so omitting it altogether for now.
