From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiddify-app: init at 2.5.7-unstable-2024-10-30
Date: Wed, 30 Oct 2024 10:18:26 +0000
Message-ID: <352012.c2446461196@nixpkgs.nixlore.dev>
In-Reply-To: <352012@nixpkgs.nixlore.dev>
References: <352012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352012#issuecomment-2446461196
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems we should substitute this: https://github.com/hiddify/hiddify-app/blob/5282cf35137076de2615c9a3d454ea10649bce29/linux/my_application.cc#L17 to `$out/share/pixmaps/hiddify.png`, then it would work fine?
