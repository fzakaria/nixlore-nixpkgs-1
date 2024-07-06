From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 06 Jul 2024 07:50:24 +0000
Message-ID: <324831.c2211697074@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2211697074
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eh noticed just now, apcu on 8.4[1] apcu fails on tests:
> 
> ```
> =====================================================================
> FAILED TEST SUMMARY
> ---------------------------------------------------------------------
> APC: apcu_entry (exception) [tests/apc_entry_002.phpt]
> =====================================================================
> ```
> 
> [1] I'm still somehow used to typing 7.4 here oO

I can build `php84` locally without any trouble. What trigger this issue on your side?
