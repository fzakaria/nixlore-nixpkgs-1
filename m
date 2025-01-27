From: "henrispriet" <henrispriet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pdftowrite
Date: Mon, 27 Jan 2025 15:21:16 +0000
Message-ID: <377318.c2616051339@nixpkgs.nixlore.dev>
In-Reply-To: <377318@nixpkgs.nixlore.dev>
References: <377318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377318#issuecomment-2616051339
X-GitHub-Login: henrispriet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far i've got [this](https://gist.github.com/henrispriet/6f430ecfd0375a68c8fa6548544896b0). `writetopdf seems to work` and `pdftowrite` works sometimes.

The following works for some pdfs:
1. `pdftowrite /path/to.pdf`
2. edit `/path/to.svgz` using stylus labs write
3. `writetopdf /path/to.svgz -o annotated.pdf`

For others, `pdftowrite /path/to.pdf` gives `subprocess.CalledProcessError: Command '['inkscape', '--pages=11', '--export-dpi=96', '--export-plain-svg', '-o', '/tmp/tmp6g425njl/output-11.svg', '/path/to.pdf']' died with <Signals.SIGABRT: 6>.` and a bunch of `terminate called after throwing an instance of 'Gio::DBus::Error'`.
