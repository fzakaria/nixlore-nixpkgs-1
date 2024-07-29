From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 08:47:11 +0000
Message-ID: <330379.c2255356643@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2255356643
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not sound like a boot failure but rather a GPU failure. Try sshing into your machine or navigating it blindly to verify whether it booted successfully otherwise. Also observe the journal from boot attempts made with the broken config and post the relevant sections.

cc @nazarewk @K900
