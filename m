From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libspelling-0.4.4
Date: Thu, 07 Nov 2024 23:25:26 +0000
Message-ID: <354260.c2463420979@nixpkgs.nixlore.dev>
In-Reply-To: <354260@nixpkgs.nixlore.dev>
References: <354260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354260#issuecomment-2463420979
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> applying patch /nix/store/89j44jyqjbk5a4k6am7jrmqsxvzchn55-source/build-aux/flatpak/libspelling_text_commits.patch

Thanks for the issue, this patch actually comes from apostrophe and the build is fixed in https://github.com/NixOS/nixpkgs/commit/39c8fd647f2976d022cf01fac2d64a2136e0ac8e. You can track the fix in https://nixpk.gs/pr-tracker.html?pr=353328
