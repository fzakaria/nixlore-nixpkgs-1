From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 08 Jan 2025 08:36:43 +0000
Message-ID: <274052.c2577073872@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-2577073872
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you just need to add
```json
"module-services-draupnir": [
  "index.html#module-services-draupnir"
]
```
for each of the IDs listed above. The "redirect" doesn't do much here but it will be useful if the module ever gets removed or renamed, or the manual finally gets split into multiple pages.
