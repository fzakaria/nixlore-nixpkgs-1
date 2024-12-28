From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 16:06:05 +0000
Message-ID: <368656.c2564369828@nixpkgs.nixlore.dev>
In-Reply-To: <368656@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#issuecomment-2564369828
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should [placeholders be removed](https://www.nngroup.com/articles/form-design-placeholders/) in favor of blank fields?

Point 1: This is only valid for things like password prompts, where the placeholder is the *only* indicator of what to add in the text fields. We have descriptions as well.

Point 2: We have labels.

Point 3: Isn't applicable. The only way to get an error is to not answer a required question.

Point 4: On GitHub, the placeholder stays visible when the cursor is on the form field.

Point 5: **This is the only point that makes me want to remove all of the placeholders.** Counterpoint, if users aren't attracted to text, but to blank space, how can we be sure that they will fill the form correctly? (Assuming they won't read the description text)

Point 6: Quite difficult, considering the significant contrast difference.

Point 7: Isn't applicable, unless it's a `value` instead of a `placeholder`.

> However, even when using labels, placing important hints or instructions within a form field can still cause the 7 issues mentioned above

Unless I did an oops, all of our placeholders are dummy examples of something that *could* be filled in. They provide no important information other than helping users know what a "clear and concise description" means.

Accessibility points:

Point 1: Invalid on GitHub, since there are high-contrast themes that should remedy this issue.

Point 2: Isn't applicable due to the reasons above.

Point 3: Fair and valid! I have no way to test (Orca has *never* worked on my systems), but I hope GitHub has competent a11y engineers behind their form design.

---

That was a nice read! If I was building a website, I'd absolutely take the advice there to heart. However, I don't think it's **fully** applicable to GitHub issue forms. I do agree w.r.t reducing information density.
