From: "Sylvain303" <Sylvain303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: stuck in "Preparing Preview" when opening the print dialog
Date: Fri, 13 Mar 2026 08:53:26 +0000
Message-ID: <272907.c4053657699@nixpkgs.nixlore.dev>
In-Reply-To: <272907@nixpkgs.nixlore.dev>
References: <272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272907#issuecomment-4053657699
X-GitHub-Login: Sylvain303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `print.prefer_system_dialog` switching, that helped. FF 144.0.2 (64 bits) (mozzila-deb - 1.0) under xubuntu 24.04.

I put back `print.prefer_system_dialog` to preview mode after removing en ghost / rogue printer:

https://github.com/user-attachments/assets/674724b1-6a37-4633-93b5-8e0c1c216187

Which solved the preview not showing up.

So this tend to confirm, that the system printer status could block FF from showing up the print preview.

System printer dialog was not impacted nor blocked.

Hope that helps.
