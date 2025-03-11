From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Tue, 11 Mar 2025 07:50:36 +0000
Message-ID: <388829.c2713031269@nixpkgs.nixlore.dev>
In-Reply-To: <388829@nixpkgs.nixlore.dev>
References: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829#issuecomment-2713031269
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm this. I get errors of the form

```
Unable to activate package ‘org-roam’.
Required package ‘emacsql-4.1.0’ is unavailable
Unable to activate package ‘magit-section’.
Required package ‘llama-0.6.1’ is unavailable
...
```
