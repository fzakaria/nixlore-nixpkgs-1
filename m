From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbkvm: 0.2.0 -> 0.3.0
Date: Mon, 16 Jun 2025 20:47:32 +0000
Message-ID: <417085.r2933432729@nixpkgs.nixlore.dev>
In-Reply-To: <417085@nixpkgs.nixlore.dev>
References: <417085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417085#pullrequestreview-2933432729
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! I tested the `usbkvm` binary, and it all looks good (mine also successfully updated the capture chip EEPROM firmware from 2020-07-07 to 2025-05-24).

I like the idea of extracting the metadata into a common expression; however, the `ms-tools` library is a mostly separate component with separate license, homepage and description. Maybe adding a separate, proper meta attrset is best?
