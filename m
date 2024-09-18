From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdemu: update packages
Date: Wed, 18 Sep 2024 20:43:17 +0000
Message-ID: <342549.c2359369663@nixpkgs.nixlore.dev>
In-Reply-To: <342549@nixpkgs.nixlore.dev>
References: <342549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342549#issuecomment-2359369663
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results are in and I have been **formally warned** by the mod team, as a first step towards getting banned.

---

@emilazy I am deeply, **deeply** disappointed that you decided to circumvent the lock, especially since you seem to be looked at as an [arbiter of justice by some](https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760391565).

I also think that in your list, you may have forgot the one instance, where I complained about a 2-weeks ultimatum being given to maintainers

4. https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2274824965

I do think I have more than adequate justifications for each of the instances listed, but as I've predicted, [nobody is going to try to hear it](https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1760460578), we're all doing this for fun and in our free time, aren't we?

> @bendlas’s self‐merge

Just out of interest: Is anybody, who's been using this argument aware, that I've not only been the sole maintainer for the cdemu packages, but also its original creator?

In fact, cdemu was the very first thing, that I packaged for NixOS, back when we were still desperate for help. The experience is what gave me confidence enough to go all-in on NixOS, because even as a novice I could create a package with a kernel module, and it's still holding up today!

Since that package is actually the reason I got my maintainer status, I think it will be more than a little poetic if it's also the reason I'm leaving. **That's** the kind of drama, I'm **actually** here for :heart_eyes:

> deeply unpleasant threads that waste a lot of contributor time and frequently involve him directing flippant snark

So many other things to respond to, so little time. I'm picking this, because it perfectly embodies the "whack-a-mole" mentality, that seems to be taking hold in the community: Me being the mole, that dared raise its head and speak.

- Real change is never pleasant. You rustaceans should know by now, or how's that introduction to linux going for you?
- It's hard to stay level-headed, when you're straw-manned to death by [flying monkeys](https://www.verywellmind.com/narcissists-and-flying-monkeys-7552473). I personally think, I've done an above-average job on this, never resorting to personal insults in exchange. may the fates treat you more favorably, when it's your turn in the outgroup.
- I think wasted time can actually be a good thing, if the direction we're going is wrong
  - especially if it's not "wasted" but actually makes people think about what we're doing. I may have failed on that one
- I think flippant snark is a very adequate reaction, when faced with the insinuation that you shouldn't have a voice in the conversation

---

> Make it one commit per package.

@dotlambda you broke it, you fix it. I've re-opened the original issue and put you as owner. I think this is fair, because even my harshest critics seem to agree that using the commit log to carry out a grudge is **way** over the line.

---

Where does this leave us?

I'm not gone yet, but I am also deeply disappointed in the mod team's idea of mediation - just a moderator interrogating me. There was no negotiation with counterparties, no weighing of facts, and the reason I'm the **only** one being formally warned is because apparently "everybody" (?) else apologized (in private? to the mod team?). And now the "mediation" is over and everybody has better things to do :unamused: 

I already ~knew~ _thought [1]_ that there was no appeal process, despite the warning being called "formal" (yes I know, nobody wants to hear it!). It still stings when its your turn. Trust me.

[1] **EDIT** After short research, I have found: https://discourse.nixos.org/t/is-there-a-process-for-appealing-a-moderator-decision/44599/36 For that mistake, I'd like to ask y'alls forgiveness.

To summarize: The overwhelming trust advance that I held for the mod team is squandered. I kind of feel like a fool now for trolling the RFC-175 folks as hard as I did, just a few weeks ago, and partaking in the laughter when people told me "those never contributed anything to nixos".

**EDIT** I want to add here, that despite that sentiment, I still trust the NixOS Moderation Team and I value them as an interest group, doing hard and important work for nixos - similar to our bulk reviewers. I am glad we have y'all.  I do accept the formal warning on a provisional basis and am currently seeking dialogue with moderation@nixos.org

---

And to everybody who's been ganging up on me, instead of seeking dialogue: Rest assured that I **will** be more careful with my wording from now on

![2024-09-18_22-35](https://github.com/user-attachments/assets/c64a784b-c884-4622-8749-5c7e017237dd)

To everybody at all: My DMs remain open

P.S.:

Please somebody more adept in tone policing tell me if this message is within bounds. I honestly have a hard time telling.

P.P.S.:

> either incapable or unwilling to productively participate

@emilazy you know what I want to tell you to do with that statement, don't you?

**EDIT** reflect on it, that is. like ... actually take a moment to reflect on it, try to take my view for a second and tell me what you think my reasons could be, that in all my time here, I have *never* said anything closely as hurtful about anybody trying to contribute. Like, even if they were ... like ... *really* annoying, right? Like ... not even if it wasn't as easily disproven as in my case, right? Like ... even if they were new and might as well have been trolling, or if they were old and quirky and way too full of themselves, or even just if they ought to have known better, right?

That said: What I think, I'm bringing to the project, politically, so far:
- I value backwards compatibility, I think it flows naturally from the same "unobviousity" that makes value types and functional programming click like they do. and same as with value types, it only works if nobody cheats.
- I think we should be extra respectful when dealing with changes of people's statuses with the NixOS project. Same as it feels good to get a warm welcome when you join a team, it's also nice to treat goodbyes with dignity.
- I expect reviewers to maintain their level of insistence on review items, proportional to their level of insight into the particular PR.

And for the record:
- I don't think DEI is a slur
- I do think a weapons manufacturer should know better than to demand their stinking logo on our project, go nixos community

And yes: If I feel any of these values threatened, I can get a bit spicy. Just tell me where the line is, I can stay within it.

What are you standing in for, politically? What would you be willing to go to the line for?

P.P.P.S.: I'll stop after this, but that's just too good to be left unsaid:

> I am not sure if the jurisdiction here falls properly under the moderation team or the Nixpkgs committer delegation team,

To quote the mod team member dealing with me; they allowed me to quote them, as long as I made clear that it was from the "mediation" phase, and not an official mod team statement:

![2024-09-18_23-08](https://github.com/user-attachments/assets/d7e4d898-1a7a-4941-87cf-315e430299f5)
