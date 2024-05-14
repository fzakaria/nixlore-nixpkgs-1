From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardrb: init at 1.35.1
Date: Tue, 14 May 2024 13:05:30 +0000
Message-ID: <310929.r2055303965@nixpkgs.nixlore.dev>
In-Reply-To: <310929@nixpkgs.nixlore.dev>
References: <310929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310929#pullrequestreview-2055303965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we want to merge this directly to master, we must remove the other updates or target staging

---

This PR rebuilds a lot of packages which means we must target staging. Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to not potentially ping a lot of people.
