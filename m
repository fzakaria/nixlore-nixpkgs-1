From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: init at 4.8.2
Date: Sat, 19 Apr 2025 15:12:13 +0000
Message-ID: <395941.c2816746419@nixpkgs.nixlore.dev>
In-Reply-To: <395941@nixpkgs.nixlore.dev>
References: <395941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395941#issuecomment-2816746419
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2025-04-19 23:10:26,562 [ERROR] EpisodeCollectionRepository: Failed to get episode collection infos for subject 504678
io.ktor.client.plugins.ClientRequestException: Client request(GET https://api.bgm.tv/v0/episodes?subject_id=504678&limit=100&offset=0) invalid: 403 . Text: "{"title":"Forbidden","details":{"path":"/v0/episodes","method":"GET","query_string":"subject_id=504678&limit=100&offset=0"},"request_id":"932d54252b4a2aa1-LHR","description":"Animeko version 4.8.1 and earlier contain a bug that causes continuous infinite requests.Please update to version 4.8.2 or later to resolve this issue."}
"
	at io.ktor.client.plugins.DefaultResponseValidationKt$addDefaultResponseValidation$1$1.invokeSuspend(DefaultResponseValidation.kt:54)
	at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
	at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:100)
	at kotlinx.coroutines.internal.LimitedDispatcher$Worker.run(LimitedDispatcher.kt:113)
	at kotlinx.coroutines.scheduling.TaskImpl.run(Tasks.kt:89)
	at kotlinx.coroutines.scheduling.CoroutineScheduler.runSafely(CoroutineScheduler.kt:586)
	at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.executeTask(CoroutineScheduler.kt:820)
	at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.runWorker(CoroutineScheduler.kt:717)
	at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.run(CoroutineScheduler.kt:704)
```

Please update
