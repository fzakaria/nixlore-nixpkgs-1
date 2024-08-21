From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: format with nixfmt-rfc-style; switch to buildComposerProject2
Date: Wed, 21 Aug 2024 08:46:20 +0000
Message-ID: <336145.c2301503751@nixpkgs.nixlore.dev>
In-Reply-To: <336145@nixpkgs.nixlore.dev>
References: <336145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336145#issuecomment-2301503751
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like something unstable in Composer when generating the file `autoload_static.php`.
> 
> ![image](https://private-user-images.githubusercontent.com/252042/359654072-2e9054e2-a70d-4a40-8c2d-1ed3ae133367.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjQyMzAyMzAsIm5iZiI6MTcyNDIyOTkzMCwicGF0aCI6Ii8yNTIwNDIvMzU5NjU0MDcyLTJlOTA1NGUyLWE3MGQtNGE0MC04YzJkLTFlZDNhZTEzMzM2Ny5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjQwODIxJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI0MDgyMVQwODQ1MzBaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT0xNjdiNTY2YWMzZThjODdiZWM0NWUzOWI2OTI2OGY2NDk4NTFmNmIxMTJkYmEzYjIzZDhjM2UyNDhhZjM3NDBlJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCZhY3Rvcl9pZD0wJmtleV9pZD0wJnJlcG9faWQ9MCJ9.n2WEtwJ7jtrl77k6fQQhTVPB1hGkuvSNjxr5GQ9h-is)

Maybe @seldaek can help here, if not, I'll debug Composer next week.
