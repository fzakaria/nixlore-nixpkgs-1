From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.0 -> 19.2.1
Date: Thu, 27 Feb 2025 19:00:25 +0000
Message-ID: <381075.c2688845328@nixpkgs.nixlore.dev>
In-Reply-To: <381075@nixpkgs.nixlore.dev>
References: <381075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381075#issuecomment-2688845328
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But Ceph is usually very data critical for people, so if anybody objects, we can also choose to not backport it.

Well, quoting [the Ceph 19.2.1 release notes](https://docs.ceph.com/en/latest/releases/squid/#v19-2-1-squid):

> This is the first backport release in the Squid series. We recommend that all users update to this release.

But I understand the rationale.

Since I would upgrade one (or more) machines to the new version it's easier for me to upgrade to the new Ceph version while keeping them at 24.11 with a temporary overlay and then drop the overlay once it's merged, so I can avoid running Ceph via an overlay as much as possible.
That however is a Me-issue, not something that should influence the backporting process as a whole.
For that, see the quote above.

---

Either way I'm hoping to get around to it this weekend.
