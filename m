From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar-shares-plugin: init at 0.5.0
Date: Thu, 19 Feb 2026 14:58:39 +0000
Message-ID: <408775.r3826442838@nixpkgs.nixlore.dev>
In-Reply-To: <408775@nixpkgs.nixlore.dev>
References: <408775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408775#pullrequestreview-3826442838
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Plugin loads, thanks!

https://github.com/user-attachments/assets/b82cef7c-0b28-46da-9407-51a20ab49ef4

(We will need `gettext` in `nativeBuildInputs` in this case or translation targets will be ignored in `strictDeps` / cross builds)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
