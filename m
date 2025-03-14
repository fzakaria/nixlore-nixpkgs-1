From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Fri, 14 Mar 2025 05:52:23 +0000
Message-ID: <376838.c2723681283@nixpkgs.nixlore.dev>
In-Reply-To: <376838@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#issuecomment-2723681283
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail on aarch64 with:

--- FAIL: TestUploadFiles/simple_Happy_image_thumbnail/preview_6_[orientation_test_6.jpeg] (1.76s)
FAIL channels/api4.TestUploadFiles/simple_Happy_image_thumbnail/preview_6_[orientation_test_6.jpeg] (re-run 1) (1.76s)

So the thumbnail generation for posts is nondeterministic on aarch64...
