From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apio-udev-rules: init at 0.9.5
Date: Sat, 08 Mar 2025 11:57:12 +0000
Message-ID: <387452.r2669123776@nixpkgs.nixlore.dev>
In-Reply-To: <387452@nixpkgs.nixlore.dev>
References: <387452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387452#pullrequestreview-2669123776
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, please squash and reorder your commits such that:

- 1st commit adds you to maintainers list:- title should be `maintainers-list: add 
zh4ngx`
- 2nd commit adds the package, squash your finalAttrs commit into this, title should be same as the PR title
