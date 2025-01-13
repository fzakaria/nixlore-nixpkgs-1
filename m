From: "DonOregano" <DonOregano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dia no longer supports creating and opening gzipped .dia files
Date: Mon, 13 Jan 2025 22:01:26 +0000
Message-ID: <373513.c2588313513@nixpkgs.nixlore.dev>
In-Reply-To: <373513@nixpkgs.nixlore.dev>
References: <373513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373513#issuecomment-2588313513
X-GitHub-Login: DonOregano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize that the title does not match the steps to reproduce. Attached is a file that has worked perfectly to open until now, but where I only get a message box with "Error loading diagram <path to file>", and the following output on stdout:
`.../block_diagram.dia:1: parser error : Start tag expected, '<' not found`

Rename the file to block_diagram.dia, github does not allow the upload of a .dia file, but wanted the extension. Do not unpack the file, dia is supposed to do that itself!
[block_diagram.dia.gz](https://github.com/user-attachments/files/18402554/block_diagram.dia.gz)
