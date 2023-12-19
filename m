From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `colloid-kde` shouldn't install KDE Plasma as a dependency, it can be used with Kvantum
Date: Tue, 19 Dec 2023 02:23:09 +0000
Message-ID: <275282.c1861999666@nixpkgs.nixlore.dev>
In-Reply-To: <275282@nixpkgs.nixlore.dev>
References: <275282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275282#issuecomment-1861999666
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe one solution in order to avoid those kde dependencies needed only for the sddm theme is to have a separate output for the sddm theme, and keep the dependencies only for it. Something like what is already done for `nordic.sddm` (the nordic sddm theme).
