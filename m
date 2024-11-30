From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Cinnamon 6.4
Date: Sat, 30 Nov 2024 16:11:54 +0000
Message-ID: <359855.c2509020636@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855#issuecomment-2509020636
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this upgrade is mostly related to:

1. The new Cinnamon built-in theme (though Mint still defaults to Mint-Y):

https://github.com/user-attachments/assets/9575fef7-156a-41ab-a01b-c6cbdb611c8f

2. Mass dialog migration (from GTK dialog to Clutter dialog):

https://github.com/user-attachments/assets/ff255023-170b-4436-bc37-4f2baa359d89
https://github.com/user-attachments/assets/c30313f6-3e10-4118-861c-31e0a5cc23a9

3. Night light (https://github.com/linuxmint/cinnamon-desktop/commit/913198430f27852544f9443a250421168d3d4466 & https://github.com/linuxmint/cinnamon-settings-daemon/commit/8c5b745c65bfd30f2aabe00e040df2905b1ba979):

https://github.com/user-attachments/assets/24afde75-047e-4802-9d3b-20bae0502058

For packaging changes, other than https://github.com/linuxmint/cinnamon-screensaver/commit/ec41dda504f471aab17aeda019e18c685c11cff8 I don't aware of major changes.
