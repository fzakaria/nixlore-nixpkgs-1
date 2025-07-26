From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Kapitano
Date: Sat, 26 Jul 2025 18:21:36 +0000
Message-ID: <416861.c3122198713@nixpkgs.nixlore.dev>
In-Reply-To: <416861@nixpkgs.nixlore.dev>
References: <416861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416861#issuecomment-3122198713
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **command_args += target # Potential command injection risk**

That is a list of args sent to `Gio.Subprocess`. Not a shell. And not a string concatenated with spaces. Even if, indeed, there's a shell injection elsewhere, that makes use of this "flaw", please point it out.

And even if it's the malware you called, it cannot be detected by most malware scanners. They are not code audit tools that help you to find small backdoors in the code.

> He became angry when questioned about security concerns , is this typical for ilegitimate open-source developers?
> He spent zero time investigating my issue
> and was quick to accuse me of malicious intent.
> He also cut off communication rather than addressing concerns transparently

I saw they became angry after you ignored their reply and opened another issue, with a tone with obvious provocative meaning. They responded to your questions before and pointed out possible factors, but did not get a positive response from you. They tried to be civil after you did that. It is you who repeatedly output emotions rather than anything more informative.

> He immediately archived the project (within an hour) suggests he wanted to prevent further scrutiny.
> and his Codeberg contact went "bye-bye" returning an error to email.

If I was the person who worked hard to write an open source project myself, and was accused by a person who was unwilling to reply to my questions, without providing any source (command output/online tool report), and repeatedly accused me of deliberately spreading malware, I would have gone away, too. What else do you think they would do? Get a lawyer?
