From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perplexica: init at 1.9.3
Date: Sat, 02 Nov 2024 15:17:37 +0000
Message-ID: <332442.r2411267870@nixpkgs.nixlore.dev>
In-Reply-To: <332442@nixpkgs.nixlore.dev>
References: <332442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332442#pullrequestreview-2411267870
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails
```
src/agents/academicSearchAgent.ts:251:18 - error TS2345: Argument of type 'AsyncGenerator<StreamEvent, any, unknown>' is not assignable to parameter of type 'IterableReadableStream<StreamEvent>'.

251     handleStream(stream, emitter);
                     ~~~~~~

src/agents/redditSearchAgent.ts:247:18 - error TS2345: Argument of type 'AsyncGenerator<StreamEvent, any, unknown>' is not assignable to parameter of type 'IterableReadableStream<StreamEvent>'.

247     handleStream(stream, emitter);
                     ~~~~~~

src/agents/webSearchAgent.ts:431:18 - error TS2345: Argument of type 'AsyncGenerator<StreamEvent, any, unknown>' is not assignable to parameter of type 'IterableReadableStream<StreamEvent>'.
  Type 'AsyncGenerator<StreamEvent, any, unknown>' is missing the following properties from type 'IterableReadableStream<StreamEvent>': reader, ensureReader, locked, cancel, and 5 more.

431     handleStream(stream, emitter);
                     ~~~~~~

src/agents/wolframAlphaSearchAgent.ts:198:18 - error TS2345: Argument of type 'AsyncGenerator<StreamEvent, any, unknown>' is not assignable to parameter of type 'IterableReadableStream<StreamEvent>'.

198     handleStream(stream, emitter);
                     ~~~~~~

src/agents/writingAssistant.ts:79:18 - error TS2345: Argument of type 'AsyncGenerator<StreamEvent, any, unknown>' is not assignable to parameter of type 'IterableReadableStream<StreamEvent>'.

79     handleStream(stream, emitter);
                    ~~~~~~

src/agents/youtubeSearchAgent.ts:248:18 - error TS2345: Argument of type 'AsyncGenerator<StreamEvent, any, unknown>' is not assignable to parameter of type 'IterableReadableStream<StreamEvent>'.

248     handleStream(stream, emitter);
                     ~~~~~~


Found 6 errors in 6 files.

Errors  Files
     1  src/agents/academicSearchAgent.ts:251
     1  src/agents/redditSearchAgent.ts:247
     1  src/agents/webSearchAgent.ts:431
     1  src/agents/wolframAlphaSearchAgent.ts:198
     1  src/agents/writingAssistant.ts:79
     1  src/agents/youtubeSearchAgent.ts:248
```
