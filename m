From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: disable flaky test
Date: Sat, 05 Oct 2024 18:09:01 +0000
Message-ID: <334172.r2349935569@nixpkgs.nixlore.dev>
In-Reply-To: <334172@nixpkgs.nixlore.dev>
References: <334172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334172#pullrequestreview-2349935569
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The fprintd package broke again on Hydra due to this test. Let's just disable it for now.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
