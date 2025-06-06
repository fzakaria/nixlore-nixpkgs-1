From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Fri, 06 Jun 2025 11:01:17 +0000
Message-ID: <406393.r2904586715@nixpkgs.nixlore.dev>
In-Reply-To: <406393@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#pullrequestreview-2904586715
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to recursively import if you are using finalAttrs.
