From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 18:53:44 +0000
Message-ID: <318101.c2156738212@nixpkgs.nixlore.dev>
In-Reply-To: <318101@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#issuecomment-2156738212
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this still need to replace the `libayatana-appindicator` library as was done [here](https://github.com/NixOS/nixpkgs/pull/289664/files#diff-cb032ab6fc41224fad7f65d1dd881c476f2dba0f75651255b72d5b3d500bb8aaR56-R58)?

doesn't seem like it, no. fairly certain this is something to do with newer versions of tauri - i noticed it in `modrinth-app` as well
